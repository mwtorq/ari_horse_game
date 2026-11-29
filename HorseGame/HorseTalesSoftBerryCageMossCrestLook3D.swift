import SceneKit
import UIKit

/// Soft HT SoftBerryCageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBerryCageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPLBlooms(on: root)
        addAPLStems(on: root)
        addAPLLeaves(on: root)
        addAPLBees(on: root)
        addAPLDew(on: root)
        addAPLGrass(on: root)
        addAPLButterfly(on: root)
        addAPLStone(on: root)
        addAPLSoil(on: root)
        addAPLCloth(on: root)
        addAPLBase(on: root)
        addAPLShadow(on: root)
        polishSoftBerryCageMossCrestMaterials(on: root)
    }

    private static func addAPLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBerryCageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPLStems(on root: SCNNode) {
        if root.childNode(withName: "htAPLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBerryCageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBerryCageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPLBees(on root: SCNNode) {
        if root.childNode(withName: "htAPLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBerryCageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPLDew(on root: SCNNode) {
        if root.childNode(withName: "htAPLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBerryCageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBerryCageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBerryCageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPLStone(on root: SCNNode) {
        if root.childNode(withName: "htAPLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBerryCageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBerryCageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBerryCageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPLBase(on root: SCNNode) {
        if root.childNode(withName: "htAPLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBerryCageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPLShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBerryCageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBerryCageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
