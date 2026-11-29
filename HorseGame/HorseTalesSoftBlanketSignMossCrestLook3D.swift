import SceneKit
import UIKit

/// Soft HT SoftBlanketSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHREBlooms(on: root)
        addHREStems(on: root)
        addHRELeaves(on: root)
        addHREBees(on: root)
        addHREDew(on: root)
        addHREGrass(on: root)
        addHREButterfly(on: root)
        addHREStone(on: root)
        addHRESoil(on: root)
        addHRECloth(on: root)
        addHREBase(on: root)
        addHREShadow(on: root)
        polishSoftBlanketSignMossCrestMaterials(on: root)
    }

    private static func addHREBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHREBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHREBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHREStems(on root: SCNNode) {
        if root.childNode(withName: "htHREStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHREStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHREBees(on root: SCNNode) {
        if root.childNode(withName: "htHREBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHREBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHREDew(on root: SCNNode) {
        if root.childNode(withName: "htHREDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHREDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHREGrass(on root: SCNNode) {
        if root.childNode(withName: "htHREGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHREGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHREButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHREButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHREButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHREStone(on root: SCNNode) {
        if root.childNode(withName: "htHREStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHREStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRESoil(on root: SCNNode) {
        if root.childNode(withName: "htHRESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlanketSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRECloth(on root: SCNNode) {
        if root.childNode(withName: "htHRECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlanketSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHREBase(on root: SCNNode) {
        if root.childNode(withName: "htHREBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHREBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlanketSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHREShadow(on root: SCNNode) {
        if root.childNode(withName: "htHREShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHREShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlanketSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
