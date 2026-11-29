import SceneKit
import UIKit

/// Soft HT SoftTumblerPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTumblerPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOSBlooms(on: root)
        addBOSStems(on: root)
        addBOSLeaves(on: root)
        addBOSBees(on: root)
        addBOSDew(on: root)
        addBOSGrass(on: root)
        addBOSButterfly(on: root)
        addBOSStone(on: root)
        addBOSSoil(on: root)
        addBOSCloth(on: root)
        addBOSBase(on: root)
        addBOSShadow(on: root)
        polishSoftTumblerPigeonMossCrestMaterials(on: root)
    }

    private static func addBOSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTumblerPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOSStems(on root: SCNNode) {
        if root.childNode(withName: "htBOSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTumblerPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTumblerPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOSBees(on root: SCNNode) {
        if root.childNode(withName: "htBOSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTumblerPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOSDew(on root: SCNNode) {
        if root.childNode(withName: "htBOSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTumblerPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTumblerPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTumblerPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOSStone(on root: SCNNode) {
        if root.childNode(withName: "htBOSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTumblerPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOSBase(on root: SCNNode) {
        if root.childNode(withName: "htBOSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTumblerPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
