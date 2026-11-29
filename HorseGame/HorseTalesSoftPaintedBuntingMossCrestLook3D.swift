import SceneKit
import UIKit

/// Soft HT SoftPaintedBuntingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintedBuntingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJOBlooms(on: root)
        addBJOStems(on: root)
        addBJOLeaves(on: root)
        addBJOBees(on: root)
        addBJODew(on: root)
        addBJOGrass(on: root)
        addBJOButterfly(on: root)
        addBJOStone(on: root)
        addBJOSoil(on: root)
        addBJOCloth(on: root)
        addBJOBase(on: root)
        addBJOShadow(on: root)
        polishSoftPaintedBuntingMossCrestMaterials(on: root)
    }

    private static func addBJOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintedBuntingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJOStems(on root: SCNNode) {
        if root.childNode(withName: "htBJOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintedBuntingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintedBuntingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJOBees(on root: SCNNode) {
        if root.childNode(withName: "htBJOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintedBuntingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJODew(on root: SCNNode) {
        if root.childNode(withName: "htBJODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintedBuntingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintedBuntingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintedBuntingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJOStone(on root: SCNNode) {
        if root.childNode(withName: "htBJOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintedBuntingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPaintedBuntingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPaintedBuntingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJOBase(on root: SCNNode) {
        if root.childNode(withName: "htBJOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPaintedBuntingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPaintedBuntingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintedBuntingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
