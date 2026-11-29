import SceneKit
import UIKit

/// Soft HT SoftSpanishTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpanishTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBROBlooms(on: root)
        addBROStems(on: root)
        addBROLeaves(on: root)
        addBROBees(on: root)
        addBRODew(on: root)
        addBROGrass(on: root)
        addBROButterfly(on: root)
        addBROStone(on: root)
        addBROSoil(on: root)
        addBROCloth(on: root)
        addBROBase(on: root)
        addBROShadow(on: root)
        polishSoftSpanishTumblerMossCrestMaterials(on: root)
    }

    private static func addBROBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBROBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBROBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpanishTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBROStems(on root: SCNNode) {
        if root.childNode(withName: "htBROStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBROStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpanishTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBROLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBROLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBROLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpanishTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBROBees(on root: SCNNode) {
        if root.childNode(withName: "htBROBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBROBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpanishTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRODew(on root: SCNNode) {
        if root.childNode(withName: "htBRODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpanishTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBROGrass(on root: SCNNode) {
        if root.childNode(withName: "htBROGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBROGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpanishTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBROButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBROButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBROButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpanishTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBROStone(on root: SCNNode) {
        if root.childNode(withName: "htBROStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBROStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpanishTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBROSoil(on root: SCNNode) {
        if root.childNode(withName: "htBROSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBROSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpanishTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBROCloth(on root: SCNNode) {
        if root.childNode(withName: "htBROCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBROCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpanishTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBROBase(on root: SCNNode) {
        if root.childNode(withName: "htBROBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBROBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpanishTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBROShadow(on root: SCNNode) {
        if root.childNode(withName: "htBROShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBROShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpanishTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpanishTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
