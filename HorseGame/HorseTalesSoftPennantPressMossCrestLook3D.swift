import SceneKit
import UIKit

/// Soft HT SoftPennantPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVYBlooms(on: root)
        addIVYStems(on: root)
        addIVYLeaves(on: root)
        addIVYBees(on: root)
        addIVYDew(on: root)
        addIVYGrass(on: root)
        addIVYButterfly(on: root)
        addIVYStone(on: root)
        addIVYSoil(on: root)
        addIVYCloth(on: root)
        addIVYBase(on: root)
        addIVYShadow(on: root)
        polishSoftPennantPressMossCrestMaterials(on: root)
    }

    private static func addIVYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVYStems(on root: SCNNode) {
        if root.childNode(withName: "htIVYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVYBees(on root: SCNNode) {
        if root.childNode(withName: "htIVYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVYDew(on root: SCNNode) {
        if root.childNode(withName: "htIVYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVYStone(on root: SCNNode) {
        if root.childNode(withName: "htIVYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVYBase(on root: SCNNode) {
        if root.childNode(withName: "htIVYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
