import SceneKit
import UIKit

/// Soft HT SoftSaddlePadWoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddlePadWoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKABlooms(on: root)
        addFKAStems(on: root)
        addFKALeaves(on: root)
        addFKABees(on: root)
        addFKADew(on: root)
        addFKAGrass(on: root)
        addFKAButterfly(on: root)
        addFKAStone(on: root)
        addFKASoil(on: root)
        addFKACloth(on: root)
        addFKABase(on: root)
        addFKAShadow(on: root)
        polishSoftSaddlePadWoolMossCrestMaterials(on: root)
    }

    private static func addFKABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddlePadWoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKAStems(on root: SCNNode) {
        if root.childNode(withName: "htFKAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddlePadWoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddlePadWoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKABees(on root: SCNNode) {
        if root.childNode(withName: "htFKABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddlePadWoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKADew(on root: SCNNode) {
        if root.childNode(withName: "htFKADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddlePadWoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddlePadWoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddlePadWoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKAStone(on root: SCNNode) {
        if root.childNode(withName: "htFKAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddlePadWoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKASoil(on root: SCNNode) {
        if root.childNode(withName: "htFKASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddlePadWoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKACloth(on root: SCNNode) {
        if root.childNode(withName: "htFKACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddlePadWoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKABase(on root: SCNNode) {
        if root.childNode(withName: "htFKABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddlePadWoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddlePadWoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddlePadWoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
