import SceneKit
import UIKit

/// Soft HT SoftCollinearHoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCollinearHoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMKBlooms(on: root)
        addDMKStems(on: root)
        addDMKLeaves(on: root)
        addDMKBees(on: root)
        addDMKDew(on: root)
        addDMKGrass(on: root)
        addDMKButterfly(on: root)
        addDMKStone(on: root)
        addDMKSoil(on: root)
        addDMKCloth(on: root)
        addDMKBase(on: root)
        addDMKShadow(on: root)
        polishSoftCollinearHoeMossCrestMaterials(on: root)
    }

    private static func addDMKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCollinearHoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMKStems(on root: SCNNode) {
        if root.childNode(withName: "htDMKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCollinearHoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCollinearHoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMKBees(on root: SCNNode) {
        if root.childNode(withName: "htDMKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCollinearHoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMKDew(on root: SCNNode) {
        if root.childNode(withName: "htDMKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCollinearHoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCollinearHoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCollinearHoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMKStone(on root: SCNNode) {
        if root.childNode(withName: "htDMKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCollinearHoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCollinearHoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCollinearHoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMKBase(on root: SCNNode) {
        if root.childNode(withName: "htDMKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCollinearHoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCollinearHoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCollinearHoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
