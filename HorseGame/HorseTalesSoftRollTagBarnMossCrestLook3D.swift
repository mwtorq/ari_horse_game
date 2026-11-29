import SceneKit
import UIKit

/// Soft HT SoftRollTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSUBlooms(on: root)
        addJSUStems(on: root)
        addJSULeaves(on: root)
        addJSUBees(on: root)
        addJSUDew(on: root)
        addJSUGrass(on: root)
        addJSUButterfly(on: root)
        addJSUStone(on: root)
        addJSUSoil(on: root)
        addJSUCloth(on: root)
        addJSUBase(on: root)
        addJSUShadow(on: root)
        polishSoftRollTagBarnMossCrestMaterials(on: root)
    }

    private static func addJSUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSUStems(on root: SCNNode) {
        if root.childNode(withName: "htJSUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSUBees(on root: SCNNode) {
        if root.childNode(withName: "htJSUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSUDew(on root: SCNNode) {
        if root.childNode(withName: "htJSUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSUStone(on root: SCNNode) {
        if root.childNode(withName: "htJSUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSUBase(on root: SCNNode) {
        if root.childNode(withName: "htJSUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
