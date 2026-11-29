import SceneKit
import UIKit

/// Soft HT SoftGroomTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBCBlooms(on: root)
        addBBCStems(on: root)
        addBBCLeaves(on: root)
        addBBCBees(on: root)
        addBBCDew(on: root)
        addBBCGrass(on: root)
        addBBCButterfly(on: root)
        addBBCStone(on: root)
        addBBCSoil(on: root)
        addBBCCloth(on: root)
        addBBCBase(on: root)
        addBBCShadow(on: root)
        polishSoftGroomTowelMossCrestMaterials(on: root)
    }

    private static func addBBCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBCStems(on root: SCNNode) {
        if root.childNode(withName: "htBBCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBCBees(on root: SCNNode) {
        if root.childNode(withName: "htBBCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBCDew(on root: SCNNode) {
        if root.childNode(withName: "htBBCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBCStone(on root: SCNNode) {
        if root.childNode(withName: "htBBCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBCBase(on root: SCNNode) {
        if root.childNode(withName: "htBBCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
