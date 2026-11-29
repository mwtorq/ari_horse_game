import SceneKit
import UIKit

/// Soft HT SoftEmblemTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUSBlooms(on: root)
        addJUSStems(on: root)
        addJUSLeaves(on: root)
        addJUSBees(on: root)
        addJUSDew(on: root)
        addJUSGrass(on: root)
        addJUSButterfly(on: root)
        addJUSStone(on: root)
        addJUSSoil(on: root)
        addJUSCloth(on: root)
        addJUSBase(on: root)
        addJUSShadow(on: root)
        polishSoftEmblemTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJUSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUSStems(on root: SCNNode) {
        if root.childNode(withName: "htJUSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUSBees(on root: SCNNode) {
        if root.childNode(withName: "htJUSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUSDew(on root: SCNNode) {
        if root.childNode(withName: "htJUSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUSStone(on root: SCNNode) {
        if root.childNode(withName: "htJUSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUSBase(on root: SCNNode) {
        if root.childNode(withName: "htJUSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
