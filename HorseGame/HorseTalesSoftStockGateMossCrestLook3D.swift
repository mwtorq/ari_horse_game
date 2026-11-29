import SceneKit
import UIKit

/// Soft HT SoftStockGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStockGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATKBlooms(on: root)
        addATKStems(on: root)
        addATKLeaves(on: root)
        addATKBees(on: root)
        addATKDew(on: root)
        addATKGrass(on: root)
        addATKButterfly(on: root)
        addATKStone(on: root)
        addATKSoil(on: root)
        addATKCloth(on: root)
        addATKBase(on: root)
        addATKShadow(on: root)
        polishSoftStockGateMossCrestMaterials(on: root)
    }

    private static func addATKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStockGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATKStems(on root: SCNNode) {
        if root.childNode(withName: "htATKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStockGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStockGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATKBees(on root: SCNNode) {
        if root.childNode(withName: "htATKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStockGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATKDew(on root: SCNNode) {
        if root.childNode(withName: "htATKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStockGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATKGrass(on root: SCNNode) {
        if root.childNode(withName: "htATKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStockGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStockGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATKStone(on root: SCNNode) {
        if root.childNode(withName: "htATKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStockGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATKSoil(on root: SCNNode) {
        if root.childNode(withName: "htATKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStockGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATKCloth(on root: SCNNode) {
        if root.childNode(withName: "htATKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStockGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATKBase(on root: SCNNode) {
        if root.childNode(withName: "htATKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStockGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATKShadow(on root: SCNNode) {
        if root.childNode(withName: "htATKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStockGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStockGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
