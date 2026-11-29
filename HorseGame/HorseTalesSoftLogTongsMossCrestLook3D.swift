import SceneKit
import UIKit

/// Soft HT SoftLogTongsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLogTongsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKIBlooms(on: root)
        addDKIStems(on: root)
        addDKILeaves(on: root)
        addDKIBees(on: root)
        addDKIDew(on: root)
        addDKIGrass(on: root)
        addDKIButterfly(on: root)
        addDKIStone(on: root)
        addDKISoil(on: root)
        addDKICloth(on: root)
        addDKIBase(on: root)
        addDKIShadow(on: root)
        polishSoftLogTongsMossCrestMaterials(on: root)
    }

    private static func addDKIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLogTongsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKIStems(on root: SCNNode) {
        if root.childNode(withName: "htDKIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLogTongsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLogTongsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKIBees(on root: SCNNode) {
        if root.childNode(withName: "htDKIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLogTongsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKIDew(on root: SCNNode) {
        if root.childNode(withName: "htDKIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLogTongsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLogTongsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLogTongsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKIStone(on root: SCNNode) {
        if root.childNode(withName: "htDKIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLogTongsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKISoil(on root: SCNNode) {
        if root.childNode(withName: "htDKISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLogTongsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKICloth(on root: SCNNode) {
        if root.childNode(withName: "htDKICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLogTongsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKIBase(on root: SCNNode) {
        if root.childNode(withName: "htDKIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLogTongsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLogTongsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLogTongsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
