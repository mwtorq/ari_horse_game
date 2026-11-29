import SceneKit
import UIKit

/// Soft HT SoftNumberFiveBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberFiveBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINIBlooms(on: root)
        addINIStems(on: root)
        addINILeaves(on: root)
        addINIBees(on: root)
        addINIDew(on: root)
        addINIGrass(on: root)
        addINIButterfly(on: root)
        addINIStone(on: root)
        addINISoil(on: root)
        addINICloth(on: root)
        addINIBase(on: root)
        addINIShadow(on: root)
        polishSoftNumberFiveBarnMossCrestMaterials(on: root)
    }

    private static func addINIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberFiveBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINIStems(on root: SCNNode) {
        if root.childNode(withName: "htINIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberFiveBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINILeaves(on root: SCNNode) {
        if root.childNode(withName: "htINILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberFiveBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINIBees(on root: SCNNode) {
        if root.childNode(withName: "htINIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberFiveBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINIDew(on root: SCNNode) {
        if root.childNode(withName: "htINIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberFiveBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINIGrass(on root: SCNNode) {
        if root.childNode(withName: "htINIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberFiveBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberFiveBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINIStone(on root: SCNNode) {
        if root.childNode(withName: "htINIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberFiveBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINISoil(on root: SCNNode) {
        if root.childNode(withName: "htINISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberFiveBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINICloth(on root: SCNNode) {
        if root.childNode(withName: "htINICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberFiveBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINIBase(on root: SCNNode) {
        if root.childNode(withName: "htINIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberFiveBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINIShadow(on root: SCNNode) {
        if root.childNode(withName: "htINIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberFiveBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberFiveBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
