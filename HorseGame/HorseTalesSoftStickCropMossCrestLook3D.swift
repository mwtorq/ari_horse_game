import SceneKit
import UIKit

/// Soft HT SoftStickCropMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStickCropMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWSBlooms(on: root)
        addBWSStems(on: root)
        addBWSLeaves(on: root)
        addBWSBees(on: root)
        addBWSDew(on: root)
        addBWSGrass(on: root)
        addBWSButterfly(on: root)
        addBWSStone(on: root)
        addBWSSoil(on: root)
        addBWSCloth(on: root)
        addBWSBase(on: root)
        addBWSShadow(on: root)
        polishSoftStickCropMossCrestMaterials(on: root)
    }

    private static func addBWSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStickCropMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWSStems(on root: SCNNode) {
        if root.childNode(withName: "htBWSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStickCropMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStickCropMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWSBees(on root: SCNNode) {
        if root.childNode(withName: "htBWSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStickCropMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWSDew(on root: SCNNode) {
        if root.childNode(withName: "htBWSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStickCropMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStickCropMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStickCropMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWSStone(on root: SCNNode) {
        if root.childNode(withName: "htBWSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStickCropMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStickCropMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStickCropMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWSBase(on root: SCNNode) {
        if root.childNode(withName: "htBWSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStickCropMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStickCropMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStickCropMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
