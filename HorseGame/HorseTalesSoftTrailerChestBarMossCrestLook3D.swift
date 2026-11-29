import SceneKit
import UIKit

/// Soft HT SoftTrailerChestBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerChestBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFULBlooms(on: root)
        addFULStems(on: root)
        addFULLeaves(on: root)
        addFULBees(on: root)
        addFULDew(on: root)
        addFULGrass(on: root)
        addFULButterfly(on: root)
        addFULStone(on: root)
        addFULSoil(on: root)
        addFULCloth(on: root)
        addFULBase(on: root)
        addFULShadow(on: root)
        polishSoftTrailerChestBarMossCrestMaterials(on: root)
    }

    private static func addFULBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFULBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerChestBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFULStems(on root: SCNNode) {
        if root.childNode(withName: "htFULStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerChestBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFULLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFULLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerChestBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFULBees(on root: SCNNode) {
        if root.childNode(withName: "htFULBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerChestBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFULDew(on root: SCNNode) {
        if root.childNode(withName: "htFULDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerChestBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFULGrass(on root: SCNNode) {
        if root.childNode(withName: "htFULGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerChestBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFULButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFULButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerChestBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFULStone(on root: SCNNode) {
        if root.childNode(withName: "htFULStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerChestBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFULSoil(on root: SCNNode) {
        if root.childNode(withName: "htFULSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerChestBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFULCloth(on root: SCNNode) {
        if root.childNode(withName: "htFULCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerChestBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFULBase(on root: SCNNode) {
        if root.childNode(withName: "htFULBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerChestBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFULShadow(on root: SCNNode) {
        if root.childNode(withName: "htFULShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFULShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerChestBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerChestBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
