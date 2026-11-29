import SceneKit
import UIKit

/// Soft HT SoftInjectionLanceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInjectionLanceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEREBlooms(on: root)
        addEREStems(on: root)
        addERELeaves(on: root)
        addEREBees(on: root)
        addEREDew(on: root)
        addEREGrass(on: root)
        addEREButterfly(on: root)
        addEREStone(on: root)
        addERESoil(on: root)
        addERECloth(on: root)
        addEREBase(on: root)
        addEREShadow(on: root)
        polishSoftInjectionLanceMossCrestMaterials(on: root)
    }

    private static func addEREBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEREBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEREBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softInjectionLanceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEREStems(on root: SCNNode) {
        if root.childNode(withName: "htEREStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEREStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softInjectionLanceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERELeaves(on root: SCNNode) {
        if root.childNode(withName: "htERELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softInjectionLanceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEREBees(on root: SCNNode) {
        if root.childNode(withName: "htEREBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEREBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softInjectionLanceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEREDew(on root: SCNNode) {
        if root.childNode(withName: "htEREDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEREDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softInjectionLanceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEREGrass(on root: SCNNode) {
        if root.childNode(withName: "htEREGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEREGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softInjectionLanceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEREButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEREButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEREButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softInjectionLanceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEREStone(on root: SCNNode) {
        if root.childNode(withName: "htEREStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEREStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softInjectionLanceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERESoil(on root: SCNNode) {
        if root.childNode(withName: "htERESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInjectionLanceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERECloth(on root: SCNNode) {
        if root.childNode(withName: "htERECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInjectionLanceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEREBase(on root: SCNNode) {
        if root.childNode(withName: "htEREBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEREBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInjectionLanceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEREShadow(on root: SCNNode) {
        if root.childNode(withName: "htEREShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEREShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInjectionLanceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInjectionLanceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
