import SceneKit
import UIKit

/// Soft HT SoftFishScaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFishScaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYmjBlooms(on: root)
        addYmjStems(on: root)
        addYmjLeaves(on: root)
        addYmjBees(on: root)
        addYmjDew(on: root)
        addYmjGrass(on: root)
        addYmjButterfly(on: root)
        addYmjStone(on: root)
        addYmjSoil(on: root)
        addYmjCloth(on: root)
        addYmjBase(on: root)
        addYmjShadow(on: root)
        polishSoftFishScaleMossCrestMaterials(on: root)
    }

    private static func addYmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFishScaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmjStems(on root: SCNNode) {
        if root.childNode(withName: "htYmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFishScaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFishScaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYmjBees(on root: SCNNode) {
        if root.childNode(withName: "htYmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFishScaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmjDew(on root: SCNNode) {
        if root.childNode(withName: "htYmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFishScaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htYmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFishScaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFishScaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmjStone(on root: SCNNode) {
        if root.childNode(withName: "htYmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFishScaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htYmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFishScaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htYmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFishScaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmjBase(on root: SCNNode) {
        if root.childNode(withName: "htYmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFishScaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htYmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFishScaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFishScaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
