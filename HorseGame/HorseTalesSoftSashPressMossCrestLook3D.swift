import SceneKit
import UIKit

/// Soft HT SoftSashPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITLBlooms(on: root)
        addITLStems(on: root)
        addITLLeaves(on: root)
        addITLBees(on: root)
        addITLDew(on: root)
        addITLGrass(on: root)
        addITLButterfly(on: root)
        addITLStone(on: root)
        addITLSoil(on: root)
        addITLCloth(on: root)
        addITLBase(on: root)
        addITLShadow(on: root)
        polishSoftSashPressMossCrestMaterials(on: root)
    }

    private static func addITLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITLStems(on root: SCNNode) {
        if root.childNode(withName: "htITLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITLBees(on root: SCNNode) {
        if root.childNode(withName: "htITLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITLDew(on root: SCNNode) {
        if root.childNode(withName: "htITLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITLGrass(on root: SCNNode) {
        if root.childNode(withName: "htITLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITLStone(on root: SCNNode) {
        if root.childNode(withName: "htITLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITLSoil(on root: SCNNode) {
        if root.childNode(withName: "htITLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITLCloth(on root: SCNNode) {
        if root.childNode(withName: "htITLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITLBase(on root: SCNNode) {
        if root.childNode(withName: "htITLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITLShadow(on root: SCNNode) {
        if root.childNode(withName: "htITLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
