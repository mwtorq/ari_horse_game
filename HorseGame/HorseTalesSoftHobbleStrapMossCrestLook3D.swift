import SceneKit
import UIKit

/// Soft HT SoftHobbleStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHobbleStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVCBlooms(on: root)
        addBVCStems(on: root)
        addBVCLeaves(on: root)
        addBVCBees(on: root)
        addBVCDew(on: root)
        addBVCGrass(on: root)
        addBVCButterfly(on: root)
        addBVCStone(on: root)
        addBVCSoil(on: root)
        addBVCCloth(on: root)
        addBVCBase(on: root)
        addBVCShadow(on: root)
        polishSoftHobbleStrapMossCrestMaterials(on: root)
    }

    private static func addBVCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHobbleStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVCStems(on root: SCNNode) {
        if root.childNode(withName: "htBVCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHobbleStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHobbleStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVCBees(on root: SCNNode) {
        if root.childNode(withName: "htBVCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHobbleStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVCDew(on root: SCNNode) {
        if root.childNode(withName: "htBVCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHobbleStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHobbleStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHobbleStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVCStone(on root: SCNNode) {
        if root.childNode(withName: "htBVCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHobbleStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHobbleStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHobbleStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVCBase(on root: SCNNode) {
        if root.childNode(withName: "htBVCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHobbleStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHobbleStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHobbleStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
