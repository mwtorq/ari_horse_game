import SceneKit
import UIKit

/// Soft HT SoftSaddleRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQXBlooms(on: root)
        addFQXStems(on: root)
        addFQXLeaves(on: root)
        addFQXBees(on: root)
        addFQXDew(on: root)
        addFQXGrass(on: root)
        addFQXButterfly(on: root)
        addFQXStone(on: root)
        addFQXSoil(on: root)
        addFQXCloth(on: root)
        addFQXBase(on: root)
        addFQXShadow(on: root)
        polishSoftSaddleRackBarnMossCrestMaterials(on: root)
    }

    private static func addFQXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQXStems(on root: SCNNode) {
        if root.childNode(withName: "htFQXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQXBees(on root: SCNNode) {
        if root.childNode(withName: "htFQXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQXDew(on root: SCNNode) {
        if root.childNode(withName: "htFQXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQXStone(on root: SCNNode) {
        if root.childNode(withName: "htFQXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQXBase(on root: SCNNode) {
        if root.childNode(withName: "htFQXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
