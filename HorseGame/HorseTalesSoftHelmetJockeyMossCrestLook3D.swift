import SceneKit
import UIKit

/// Soft HT SoftHelmetJockeyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetJockeyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKLBlooms(on: root)
        addFKLStems(on: root)
        addFKLLeaves(on: root)
        addFKLBees(on: root)
        addFKLDew(on: root)
        addFKLGrass(on: root)
        addFKLButterfly(on: root)
        addFKLStone(on: root)
        addFKLSoil(on: root)
        addFKLCloth(on: root)
        addFKLBase(on: root)
        addFKLShadow(on: root)
        polishSoftHelmetJockeyMossCrestMaterials(on: root)
    }

    private static func addFKLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetJockeyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKLStems(on root: SCNNode) {
        if root.childNode(withName: "htFKLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetJockeyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetJockeyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKLBees(on root: SCNNode) {
        if root.childNode(withName: "htFKLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetJockeyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKLDew(on root: SCNNode) {
        if root.childNode(withName: "htFKLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetJockeyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetJockeyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetJockeyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKLStone(on root: SCNNode) {
        if root.childNode(withName: "htFKLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetJockeyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetJockeyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetJockeyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKLBase(on root: SCNNode) {
        if root.childNode(withName: "htFKLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetJockeyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetJockeyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetJockeyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
