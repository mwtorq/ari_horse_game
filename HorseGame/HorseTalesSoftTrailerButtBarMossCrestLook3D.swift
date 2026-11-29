import SceneKit
import UIKit

/// Soft HT SoftTrailerButtBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerButtBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUKBlooms(on: root)
        addFUKStems(on: root)
        addFUKLeaves(on: root)
        addFUKBees(on: root)
        addFUKDew(on: root)
        addFUKGrass(on: root)
        addFUKButterfly(on: root)
        addFUKStone(on: root)
        addFUKSoil(on: root)
        addFUKCloth(on: root)
        addFUKBase(on: root)
        addFUKShadow(on: root)
        polishSoftTrailerButtBarMossCrestMaterials(on: root)
    }

    private static func addFUKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerButtBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUKStems(on root: SCNNode) {
        if root.childNode(withName: "htFUKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerButtBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerButtBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUKBees(on root: SCNNode) {
        if root.childNode(withName: "htFUKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerButtBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUKDew(on root: SCNNode) {
        if root.childNode(withName: "htFUKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerButtBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerButtBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerButtBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUKStone(on root: SCNNode) {
        if root.childNode(withName: "htFUKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerButtBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerButtBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerButtBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUKBase(on root: SCNNode) {
        if root.childNode(withName: "htFUKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerButtBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerButtBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerButtBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
