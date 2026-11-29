import SceneKit
import UIKit

/// Soft HT SoftStirrupTreadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupTreadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWOBlooms(on: root)
        addHWOStems(on: root)
        addHWOLeaves(on: root)
        addHWOBees(on: root)
        addHWODew(on: root)
        addHWOGrass(on: root)
        addHWOButterfly(on: root)
        addHWOStone(on: root)
        addHWOSoil(on: root)
        addHWOCloth(on: root)
        addHWOBase(on: root)
        addHWOShadow(on: root)
        polishSoftStirrupTreadMossCrestMaterials(on: root)
    }

    private static func addHWOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupTreadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWOStems(on root: SCNNode) {
        if root.childNode(withName: "htHWOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupTreadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupTreadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWOBees(on root: SCNNode) {
        if root.childNode(withName: "htHWOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupTreadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWODew(on root: SCNNode) {
        if root.childNode(withName: "htHWODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupTreadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupTreadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupTreadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWOStone(on root: SCNNode) {
        if root.childNode(withName: "htHWOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupTreadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupTreadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupTreadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWOBase(on root: SCNNode) {
        if root.childNode(withName: "htHWOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupTreadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupTreadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupTreadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
