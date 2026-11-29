import SceneKit
import UIKit

/// Soft HT SoftFrameHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrameHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAABlooms(on: root)
        addEAAStems(on: root)
        addEAALeaves(on: root)
        addEAABees(on: root)
        addEAADew(on: root)
        addEAAGrass(on: root)
        addEAAButterfly(on: root)
        addEAAStone(on: root)
        addEAASoil(on: root)
        addEAACloth(on: root)
        addEAABase(on: root)
        addEAAShadow(on: root)
        polishSoftFrameHookMossCrestMaterials(on: root)
    }

    private static func addEAABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrameHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAAStems(on root: SCNNode) {
        if root.childNode(withName: "htEAAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrameHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrameHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAABees(on root: SCNNode) {
        if root.childNode(withName: "htEAABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrameHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAADew(on root: SCNNode) {
        if root.childNode(withName: "htEAADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrameHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrameHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrameHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAAStone(on root: SCNNode) {
        if root.childNode(withName: "htEAAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrameHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAASoil(on root: SCNNode) {
        if root.childNode(withName: "htEAASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFrameHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAACloth(on root: SCNNode) {
        if root.childNode(withName: "htEAACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFrameHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAABase(on root: SCNNode) {
        if root.childNode(withName: "htEAABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFrameHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFrameHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrameHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
