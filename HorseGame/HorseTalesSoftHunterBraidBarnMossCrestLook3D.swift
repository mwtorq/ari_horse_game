import SceneKit
import UIKit

/// Soft HT SoftHunterBraidBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHunterBraidBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSNBlooms(on: root)
        addFSNStems(on: root)
        addFSNLeaves(on: root)
        addFSNBees(on: root)
        addFSNDew(on: root)
        addFSNGrass(on: root)
        addFSNButterfly(on: root)
        addFSNStone(on: root)
        addFSNSoil(on: root)
        addFSNCloth(on: root)
        addFSNBase(on: root)
        addFSNShadow(on: root)
        polishSoftHunterBraidBarnMossCrestMaterials(on: root)
    }

    private static func addFSNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHunterBraidBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSNStems(on root: SCNNode) {
        if root.childNode(withName: "htFSNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHunterBraidBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHunterBraidBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSNBees(on root: SCNNode) {
        if root.childNode(withName: "htFSNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHunterBraidBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSNDew(on root: SCNNode) {
        if root.childNode(withName: "htFSNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHunterBraidBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHunterBraidBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHunterBraidBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSNStone(on root: SCNNode) {
        if root.childNode(withName: "htFSNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHunterBraidBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHunterBraidBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHunterBraidBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSNBase(on root: SCNNode) {
        if root.childNode(withName: "htFSNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHunterBraidBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHunterBraidBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHunterBraidBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
