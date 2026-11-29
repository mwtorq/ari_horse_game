import SceneKit
import UIKit

/// Soft HT SoftCircleGuideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCircleGuideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJLBlooms(on: root)
        addEJLStems(on: root)
        addEJLLeaves(on: root)
        addEJLBees(on: root)
        addEJLDew(on: root)
        addEJLGrass(on: root)
        addEJLButterfly(on: root)
        addEJLStone(on: root)
        addEJLSoil(on: root)
        addEJLCloth(on: root)
        addEJLBase(on: root)
        addEJLShadow(on: root)
        polishSoftCircleGuideMossCrestMaterials(on: root)
    }

    private static func addEJLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCircleGuideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJLStems(on root: SCNNode) {
        if root.childNode(withName: "htEJLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCircleGuideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCircleGuideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJLBees(on root: SCNNode) {
        if root.childNode(withName: "htEJLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCircleGuideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJLDew(on root: SCNNode) {
        if root.childNode(withName: "htEJLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCircleGuideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCircleGuideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCircleGuideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJLStone(on root: SCNNode) {
        if root.childNode(withName: "htEJLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCircleGuideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCircleGuideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCircleGuideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJLBase(on root: SCNNode) {
        if root.childNode(withName: "htEJLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCircleGuideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCircleGuideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCircleGuideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
