import SceneKit
import UIKit

/// Soft HT SoftGaiterBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGaiterBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAHBlooms(on: root)
        addFAHStems(on: root)
        addFAHLeaves(on: root)
        addFAHBees(on: root)
        addFAHDew(on: root)
        addFAHGrass(on: root)
        addFAHButterfly(on: root)
        addFAHStone(on: root)
        addFAHSoil(on: root)
        addFAHCloth(on: root)
        addFAHBase(on: root)
        addFAHShadow(on: root)
        polishSoftGaiterBootMossCrestMaterials(on: root)
    }

    private static func addFAHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGaiterBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAHStems(on root: SCNNode) {
        if root.childNode(withName: "htFAHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGaiterBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGaiterBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAHBees(on root: SCNNode) {
        if root.childNode(withName: "htFAHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGaiterBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAHDew(on root: SCNNode) {
        if root.childNode(withName: "htFAHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGaiterBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGaiterBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGaiterBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAHStone(on root: SCNNode) {
        if root.childNode(withName: "htFAHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGaiterBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGaiterBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGaiterBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAHBase(on root: SCNNode) {
        if root.childNode(withName: "htFAHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGaiterBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGaiterBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGaiterBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
