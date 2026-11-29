import SceneKit
import UIKit

/// Soft HT SoftLaserCutterMiniMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaserCutterMiniMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWSBlooms(on: root)
        addEWSStems(on: root)
        addEWSLeaves(on: root)
        addEWSBees(on: root)
        addEWSDew(on: root)
        addEWSGrass(on: root)
        addEWSButterfly(on: root)
        addEWSStone(on: root)
        addEWSSoil(on: root)
        addEWSCloth(on: root)
        addEWSBase(on: root)
        addEWSShadow(on: root)
        polishSoftLaserCutterMiniMossCrestMaterials(on: root)
    }

    private static func addEWSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaserCutterMiniMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWSStems(on root: SCNNode) {
        if root.childNode(withName: "htEWSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaserCutterMiniMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaserCutterMiniMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWSBees(on root: SCNNode) {
        if root.childNode(withName: "htEWSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaserCutterMiniMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWSDew(on root: SCNNode) {
        if root.childNode(withName: "htEWSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaserCutterMiniMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaserCutterMiniMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaserCutterMiniMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWSStone(on root: SCNNode) {
        if root.childNode(withName: "htEWSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaserCutterMiniMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaserCutterMiniMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaserCutterMiniMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWSBase(on root: SCNNode) {
        if root.childNode(withName: "htEWSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaserCutterMiniMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaserCutterMiniMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaserCutterMiniMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
