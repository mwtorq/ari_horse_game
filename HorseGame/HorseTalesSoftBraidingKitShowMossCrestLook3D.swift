import SceneKit
import UIKit

/// Soft HT SoftBraidingKitShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBraidingKitShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTLBlooms(on: root)
        addFTLStems(on: root)
        addFTLLeaves(on: root)
        addFTLBees(on: root)
        addFTLDew(on: root)
        addFTLGrass(on: root)
        addFTLButterfly(on: root)
        addFTLStone(on: root)
        addFTLSoil(on: root)
        addFTLCloth(on: root)
        addFTLBase(on: root)
        addFTLShadow(on: root)
        polishSoftBraidingKitShowMossCrestMaterials(on: root)
    }

    private static func addFTLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBraidingKitShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTLStems(on root: SCNNode) {
        if root.childNode(withName: "htFTLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBraidingKitShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBraidingKitShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTLBees(on root: SCNNode) {
        if root.childNode(withName: "htFTLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBraidingKitShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTLDew(on root: SCNNode) {
        if root.childNode(withName: "htFTLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBraidingKitShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBraidingKitShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBraidingKitShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTLStone(on root: SCNNode) {
        if root.childNode(withName: "htFTLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBraidingKitShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBraidingKitShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBraidingKitShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTLBase(on root: SCNNode) {
        if root.childNode(withName: "htFTLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBraidingKitShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBraidingKitShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBraidingKitShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
