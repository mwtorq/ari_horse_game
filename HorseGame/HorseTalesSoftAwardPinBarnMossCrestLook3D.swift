import SceneKit
import UIKit

/// Soft HT SoftAwardPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBABlooms(on: root)
        addJBAStems(on: root)
        addJBALeaves(on: root)
        addJBABees(on: root)
        addJBADew(on: root)
        addJBAGrass(on: root)
        addJBAButterfly(on: root)
        addJBAStone(on: root)
        addJBASoil(on: root)
        addJBACloth(on: root)
        addJBABase(on: root)
        addJBAShadow(on: root)
        polishSoftAwardPinBarnMossCrestMaterials(on: root)
    }

    private static func addJBABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBAStems(on root: SCNNode) {
        if root.childNode(withName: "htJBAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBABees(on root: SCNNode) {
        if root.childNode(withName: "htJBABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBADew(on root: SCNNode) {
        if root.childNode(withName: "htJBADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBAStone(on root: SCNNode) {
        if root.childNode(withName: "htJBAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBASoil(on root: SCNNode) {
        if root.childNode(withName: "htJBASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBACloth(on root: SCNNode) {
        if root.childNode(withName: "htJBACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBABase(on root: SCNNode) {
        if root.childNode(withName: "htJBABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
