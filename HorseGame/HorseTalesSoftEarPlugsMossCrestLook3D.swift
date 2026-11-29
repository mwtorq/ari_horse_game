import SceneKit
import UIKit

/// Soft HT SoftEarPlugsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEarPlugsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXOBlooms(on: root)
        addCXOStems(on: root)
        addCXOLeaves(on: root)
        addCXOBees(on: root)
        addCXODew(on: root)
        addCXOGrass(on: root)
        addCXOButterfly(on: root)
        addCXOStone(on: root)
        addCXOSoil(on: root)
        addCXOCloth(on: root)
        addCXOBase(on: root)
        addCXOShadow(on: root)
        polishSoftEarPlugsMossCrestMaterials(on: root)
    }

    private static func addCXOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEarPlugsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXOStems(on root: SCNNode) {
        if root.childNode(withName: "htCXOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEarPlugsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEarPlugsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXOBees(on root: SCNNode) {
        if root.childNode(withName: "htCXOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEarPlugsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXODew(on root: SCNNode) {
        if root.childNode(withName: "htCXODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEarPlugsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEarPlugsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEarPlugsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXOStone(on root: SCNNode) {
        if root.childNode(withName: "htCXOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEarPlugsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEarPlugsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEarPlugsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXOBase(on root: SCNNode) {
        if root.childNode(withName: "htCXOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEarPlugsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEarPlugsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEarPlugsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
