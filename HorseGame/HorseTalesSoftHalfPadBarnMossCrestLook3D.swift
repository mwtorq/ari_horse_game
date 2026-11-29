import SceneKit
import UIKit

/// Soft HT SoftHalfPadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalfPadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKCBlooms(on: root)
        addFKCStems(on: root)
        addFKCLeaves(on: root)
        addFKCBees(on: root)
        addFKCDew(on: root)
        addFKCGrass(on: root)
        addFKCButterfly(on: root)
        addFKCStone(on: root)
        addFKCSoil(on: root)
        addFKCCloth(on: root)
        addFKCBase(on: root)
        addFKCShadow(on: root)
        polishSoftHalfPadBarnMossCrestMaterials(on: root)
    }

    private static func addFKCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalfPadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKCStems(on root: SCNNode) {
        if root.childNode(withName: "htFKCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalfPadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalfPadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKCBees(on root: SCNNode) {
        if root.childNode(withName: "htFKCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalfPadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKCDew(on root: SCNNode) {
        if root.childNode(withName: "htFKCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalfPadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalfPadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalfPadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKCStone(on root: SCNNode) {
        if root.childNode(withName: "htFKCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalfPadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalfPadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalfPadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKCBase(on root: SCNNode) {
        if root.childNode(withName: "htFKCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalfPadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalfPadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalfPadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
