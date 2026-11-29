import SceneKit
import UIKit

/// Soft HT SoftBonfireRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBonfireRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLneBlooms(on: root)
        addLneStems(on: root)
        addLneLeaves(on: root)
        addLneBees(on: root)
        addLneDew(on: root)
        addLneGrass(on: root)
        addLneButterfly(on: root)
        addLneStone(on: root)
        addLneSoil(on: root)
        addLneCloth(on: root)
        addLneBase(on: root)
        addLneShadow(on: root)
        polishSoftBonfireRingMossCrestMaterials(on: root)
    }

    private static func addLneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBonfireRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLneStems(on root: SCNNode) {
        if root.childNode(withName: "htLneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBonfireRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBonfireRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLneBees(on root: SCNNode) {
        if root.childNode(withName: "htLneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBonfireRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLneDew(on root: SCNNode) {
        if root.childNode(withName: "htLneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBonfireRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLneGrass(on root: SCNNode) {
        if root.childNode(withName: "htLneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBonfireRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBonfireRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLneStone(on root: SCNNode) {
        if root.childNode(withName: "htLneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBonfireRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLneSoil(on root: SCNNode) {
        if root.childNode(withName: "htLneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBonfireRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLneCloth(on root: SCNNode) {
        if root.childNode(withName: "htLneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBonfireRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLneBase(on root: SCNNode) {
        if root.childNode(withName: "htLneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBonfireRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLneShadow(on root: SCNNode) {
        if root.childNode(withName: "htLneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLneShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBonfireRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBonfireRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
