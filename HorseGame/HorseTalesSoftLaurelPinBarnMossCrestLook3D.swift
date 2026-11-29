import SceneKit
import UIKit

/// Soft HT SoftLaurelPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJESBlooms(on: root)
        addJESStems(on: root)
        addJESLeaves(on: root)
        addJESBees(on: root)
        addJESDew(on: root)
        addJESGrass(on: root)
        addJESButterfly(on: root)
        addJESStone(on: root)
        addJESSoil(on: root)
        addJESCloth(on: root)
        addJESBase(on: root)
        addJESShadow(on: root)
        polishSoftLaurelPinBarnMossCrestMaterials(on: root)
    }

    private static func addJESBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJESBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJESStems(on root: SCNNode) {
        if root.childNode(withName: "htJESStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJESLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJESLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJESBees(on root: SCNNode) {
        if root.childNode(withName: "htJESBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJESDew(on root: SCNNode) {
        if root.childNode(withName: "htJESDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJESGrass(on root: SCNNode) {
        if root.childNode(withName: "htJESGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJESButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJESButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJESStone(on root: SCNNode) {
        if root.childNode(withName: "htJESStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJESSoil(on root: SCNNode) {
        if root.childNode(withName: "htJESSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJESCloth(on root: SCNNode) {
        if root.childNode(withName: "htJESCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJESBase(on root: SCNNode) {
        if root.childNode(withName: "htJESBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJESShadow(on root: SCNNode) {
        if root.childNode(withName: "htJESShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJESShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
