import SceneKit
import UIKit

/// Soft HT SoftTackRoomBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIKBlooms(on: root)
        addHIKStems(on: root)
        addHIKLeaves(on: root)
        addHIKBees(on: root)
        addHIKDew(on: root)
        addHIKGrass(on: root)
        addHIKButterfly(on: root)
        addHIKStone(on: root)
        addHIKSoil(on: root)
        addHIKCloth(on: root)
        addHIKBase(on: root)
        addHIKShadow(on: root)
        polishSoftTackRoomBrushMossCrestMaterials(on: root)
    }

    private static func addHIKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIKStems(on root: SCNNode) {
        if root.childNode(withName: "htHIKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIKBees(on root: SCNNode) {
        if root.childNode(withName: "htHIKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIKDew(on root: SCNNode) {
        if root.childNode(withName: "htHIKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIKStone(on root: SCNNode) {
        if root.childNode(withName: "htHIKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIKBase(on root: SCNNode) {
        if root.childNode(withName: "htHIKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
