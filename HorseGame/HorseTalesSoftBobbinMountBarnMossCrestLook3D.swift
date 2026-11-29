import SceneKit
import UIKit

/// Soft HT SoftBobbinMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEKBlooms(on: root)
        addKEKStems(on: root)
        addKEKLeaves(on: root)
        addKEKBees(on: root)
        addKEKDew(on: root)
        addKEKGrass(on: root)
        addKEKButterfly(on: root)
        addKEKStone(on: root)
        addKEKSoil(on: root)
        addKEKCloth(on: root)
        addKEKBase(on: root)
        addKEKShadow(on: root)
        polishSoftBobbinMountBarnMossCrestMaterials(on: root)
    }

    private static func addKEKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEKStems(on root: SCNNode) {
        if root.childNode(withName: "htKEKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEKBees(on root: SCNNode) {
        if root.childNode(withName: "htKEKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEKDew(on root: SCNNode) {
        if root.childNode(withName: "htKEKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEKStone(on root: SCNNode) {
        if root.childNode(withName: "htKEKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEKBase(on root: SCNNode) {
        if root.childNode(withName: "htKEKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
