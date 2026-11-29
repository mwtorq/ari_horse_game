import SceneKit
import UIKit

/// Soft HT SoftOldMansBeardCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOldMansBeardCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOldBlooms(on: root)
        addOldStems(on: root)
        addOldLeaves(on: root)
        addOldBees(on: root)
        addOldDew(on: root)
        addOldGrass(on: root)
        addOldButterfly(on: root)
        addOldStone(on: root)
        addOldSoil(on: root)
        addOldCloth(on: root)
        addOldBase(on: root)
        addOldShadow(on: root)
        polishSoftOldMansBeardCrestMaterials(on: root)
    }

    private static func addOldBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOldBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOldMansBeardCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOldStems(on root: SCNNode) {
        if root.childNode(withName: "htOldStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOldMansBeardCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOldLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOldLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOldMansBeardCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOldBees(on root: SCNNode) {
        if root.childNode(withName: "htOldBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOldMansBeardCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOldDew(on root: SCNNode) {
        if root.childNode(withName: "htOldDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOldMansBeardCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOldGrass(on root: SCNNode) {
        if root.childNode(withName: "htOldGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOldMansBeardCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOldButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOldButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOldMansBeardCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOldStone(on root: SCNNode) {
        if root.childNode(withName: "htOldStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOldMansBeardCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOldSoil(on root: SCNNode) {
        if root.childNode(withName: "htOldSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOldMansBeardCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOldCloth(on root: SCNNode) {
        if root.childNode(withName: "htOldCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOldMansBeardCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOldBase(on root: SCNNode) {
        if root.childNode(withName: "htOldBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOldMansBeardCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOldShadow(on root: SCNNode) {
        if root.childNode(withName: "htOldShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOldShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOldMansBeardCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOldMansBeardCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
