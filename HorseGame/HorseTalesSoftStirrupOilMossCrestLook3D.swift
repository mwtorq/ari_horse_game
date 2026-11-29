import SceneKit
import UIKit

/// Soft HT SoftStirrupOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWSBlooms(on: root)
        addHWSStems(on: root)
        addHWSLeaves(on: root)
        addHWSBees(on: root)
        addHWSDew(on: root)
        addHWSGrass(on: root)
        addHWSButterfly(on: root)
        addHWSStone(on: root)
        addHWSSoil(on: root)
        addHWSCloth(on: root)
        addHWSBase(on: root)
        addHWSShadow(on: root)
        polishSoftStirrupOilMossCrestMaterials(on: root)
    }

    private static func addHWSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWSStems(on root: SCNNode) {
        if root.childNode(withName: "htHWSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWSBees(on root: SCNNode) {
        if root.childNode(withName: "htHWSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWSDew(on root: SCNNode) {
        if root.childNode(withName: "htHWSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWSStone(on root: SCNNode) {
        if root.childNode(withName: "htHWSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWSBase(on root: SCNNode) {
        if root.childNode(withName: "htHWSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
