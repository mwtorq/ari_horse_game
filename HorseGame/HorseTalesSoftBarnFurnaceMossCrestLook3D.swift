import SceneKit
import UIKit

/// Soft HT SoftBarnFurnaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnFurnaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQABlooms(on: root)
        addGQAStems(on: root)
        addGQALeaves(on: root)
        addGQABees(on: root)
        addGQADew(on: root)
        addGQAGrass(on: root)
        addGQAButterfly(on: root)
        addGQAStone(on: root)
        addGQASoil(on: root)
        addGQACloth(on: root)
        addGQABase(on: root)
        addGQAShadow(on: root)
        polishSoftBarnFurnaceMossCrestMaterials(on: root)
    }

    private static func addGQABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnFurnaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQAStems(on root: SCNNode) {
        if root.childNode(withName: "htGQAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnFurnaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnFurnaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQABees(on root: SCNNode) {
        if root.childNode(withName: "htGQABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnFurnaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQADew(on root: SCNNode) {
        if root.childNode(withName: "htGQADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnFurnaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnFurnaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnFurnaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQAStone(on root: SCNNode) {
        if root.childNode(withName: "htGQAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnFurnaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQASoil(on root: SCNNode) {
        if root.childNode(withName: "htGQASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnFurnaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQACloth(on root: SCNNode) {
        if root.childNode(withName: "htGQACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnFurnaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQABase(on root: SCNNode) {
        if root.childNode(withName: "htGQABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnFurnaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnFurnaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnFurnaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
