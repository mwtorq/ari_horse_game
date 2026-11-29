import SceneKit
import UIKit

/// Soft HT SoftBellBootPairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBellBootPairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTKBlooms(on: root)
        addBTKStems(on: root)
        addBTKLeaves(on: root)
        addBTKBees(on: root)
        addBTKDew(on: root)
        addBTKGrass(on: root)
        addBTKButterfly(on: root)
        addBTKStone(on: root)
        addBTKSoil(on: root)
        addBTKCloth(on: root)
        addBTKBase(on: root)
        addBTKShadow(on: root)
        polishSoftBellBootPairMossCrestMaterials(on: root)
    }

    private static func addBTKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBellBootPairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTKStems(on root: SCNNode) {
        if root.childNode(withName: "htBTKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBellBootPairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBellBootPairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTKBees(on root: SCNNode) {
        if root.childNode(withName: "htBTKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBellBootPairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTKDew(on root: SCNNode) {
        if root.childNode(withName: "htBTKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBellBootPairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBellBootPairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBellBootPairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTKStone(on root: SCNNode) {
        if root.childNode(withName: "htBTKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBellBootPairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBellBootPairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBellBootPairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTKBase(on root: SCNNode) {
        if root.childNode(withName: "htBTKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBellBootPairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBellBootPairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBellBootPairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
