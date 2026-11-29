import SceneKit
import UIKit

/// Soft HT SoftBrakeCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrakeCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTKBlooms(on: root)
        addCTKStems(on: root)
        addCTKLeaves(on: root)
        addCTKBees(on: root)
        addCTKDew(on: root)
        addCTKGrass(on: root)
        addCTKButterfly(on: root)
        addCTKStone(on: root)
        addCTKSoil(on: root)
        addCTKCloth(on: root)
        addCTKBase(on: root)
        addCTKShadow(on: root)
        polishSoftBrakeCleanerMossCrestMaterials(on: root)
    }

    private static func addCTKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrakeCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTKStems(on root: SCNNode) {
        if root.childNode(withName: "htCTKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrakeCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrakeCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTKBees(on root: SCNNode) {
        if root.childNode(withName: "htCTKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrakeCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTKDew(on root: SCNNode) {
        if root.childNode(withName: "htCTKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrakeCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrakeCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrakeCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTKStone(on root: SCNNode) {
        if root.childNode(withName: "htCTKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrakeCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrakeCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrakeCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTKBase(on root: SCNNode) {
        if root.childNode(withName: "htCTKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrakeCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrakeCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrakeCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
