import SceneKit
import UIKit

/// Soft HT SoftSwallowtailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwallowtailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPneBlooms(on: root)
        addPneStems(on: root)
        addPneLeaves(on: root)
        addPneBees(on: root)
        addPneDew(on: root)
        addPneGrass(on: root)
        addPneButterfly(on: root)
        addPneStone(on: root)
        addPneSoil(on: root)
        addPneCloth(on: root)
        addPneBase(on: root)
        addPneShadow(on: root)
        polishSoftSwallowtailMossCrestMaterials(on: root)
    }

    private static func addPneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwallowtailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPneStems(on root: SCNNode) {
        if root.childNode(withName: "htPneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwallowtailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwallowtailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPneBees(on root: SCNNode) {
        if root.childNode(withName: "htPneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwallowtailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPneDew(on root: SCNNode) {
        if root.childNode(withName: "htPneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwallowtailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPneGrass(on root: SCNNode) {
        if root.childNode(withName: "htPneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwallowtailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwallowtailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPneStone(on root: SCNNode) {
        if root.childNode(withName: "htPneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwallowtailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPneSoil(on root: SCNNode) {
        if root.childNode(withName: "htPneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowtailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPneCloth(on root: SCNNode) {
        if root.childNode(withName: "htPneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowtailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPneBase(on root: SCNNode) {
        if root.childNode(withName: "htPneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowtailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPneShadow(on root: SCNNode) {
        if root.childNode(withName: "htPneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPneShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowtailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwallowtailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
