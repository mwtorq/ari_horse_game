import SceneKit
import UIKit

/// Soft HT SoftNeckCollarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeckCollarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXOBlooms(on: root)
        addBXOStems(on: root)
        addBXOLeaves(on: root)
        addBXOBees(on: root)
        addBXODew(on: root)
        addBXOGrass(on: root)
        addBXOButterfly(on: root)
        addBXOStone(on: root)
        addBXOSoil(on: root)
        addBXOCloth(on: root)
        addBXOBase(on: root)
        addBXOShadow(on: root)
        polishSoftNeckCollarMossCrestMaterials(on: root)
    }

    private static func addBXOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeckCollarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXOStems(on root: SCNNode) {
        if root.childNode(withName: "htBXOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeckCollarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeckCollarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXOBees(on root: SCNNode) {
        if root.childNode(withName: "htBXOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeckCollarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXODew(on root: SCNNode) {
        if root.childNode(withName: "htBXODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeckCollarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeckCollarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeckCollarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXOStone(on root: SCNNode) {
        if root.childNode(withName: "htBXOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeckCollarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeckCollarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeckCollarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXOBase(on root: SCNNode) {
        if root.childNode(withName: "htBXOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeckCollarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeckCollarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeckCollarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
