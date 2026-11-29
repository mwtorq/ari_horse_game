import SceneKit
import UIKit

/// Soft HT SoftCrescentspotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrescentspotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXneBlooms(on: root)
        addXneStems(on: root)
        addXneLeaves(on: root)
        addXneBees(on: root)
        addXneDew(on: root)
        addXneGrass(on: root)
        addXneButterfly(on: root)
        addXneStone(on: root)
        addXneSoil(on: root)
        addXneCloth(on: root)
        addXneBase(on: root)
        addXneShadow(on: root)
        polishSoftCrescentspotMossCrestMaterials(on: root)
    }

    private static func addXneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrescentspotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXneStems(on root: SCNNode) {
        if root.childNode(withName: "htXneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrescentspotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrescentspotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXneBees(on root: SCNNode) {
        if root.childNode(withName: "htXneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrescentspotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXneDew(on root: SCNNode) {
        if root.childNode(withName: "htXneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrescentspotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXneGrass(on root: SCNNode) {
        if root.childNode(withName: "htXneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrescentspotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrescentspotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXneStone(on root: SCNNode) {
        if root.childNode(withName: "htXneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrescentspotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXneSoil(on root: SCNNode) {
        if root.childNode(withName: "htXneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrescentspotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXneCloth(on root: SCNNode) {
        if root.childNode(withName: "htXneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrescentspotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXneBase(on root: SCNNode) {
        if root.childNode(withName: "htXneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrescentspotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXneShadow(on root: SCNNode) {
        if root.childNode(withName: "htXneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXneShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrescentspotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrescentspotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
