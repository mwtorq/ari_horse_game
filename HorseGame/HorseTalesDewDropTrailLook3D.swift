import SceneKit
import UIKit

/// Soft HT DewDropTrail accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDewDropTrailLook3D {

    static func applyAll(on root: SCNNode) {
        addDewBlooms(on: root)
        addDewStems(on: root)
        addDewLeaves(on: root)
        addDewBees(on: root)
        addDewDew(on: root)
        addDewGrass(on: root)
        addDewButterfly(on: root)
        addDewStone(on: root)
        addDewSoil(on: root)
        addDewCloth(on: root)
        addDewBase(on: root)
        addDewShadow(on: root)
        polishDewDropTrailMaterials(on: root)
    }

    private static func addDewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDtrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.dewDropTrailBloom(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.06, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDewStems(on root: SCNNode) {
        if root.childNode(withName: "htDtrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.dewDropTrailStem(index: i)
            s.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.03, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addDewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDtrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.dewDropTrailLeaf(index: i)
            l.position = SCNVector3(p.x + -0.45 + Float(i) * 0.12, 0.09, p.z + 0.5499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDewBees(on root: SCNNode) {
        if root.childNode(withName: "htDtrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.dewDropTrailBee(index: i)
            b.position = SCNVector3(p.x + -0.30000000000000004 + Float(i) * 0.12, 0.18, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDewDew(on root: SCNNode) {
        if root.childNode(withName: "htDtrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.dewDropTrailDew(index: i)
            d.position = SCNVector3(p.x + -0.35000000000000003 + Float(i) * 0.08, 0.05, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDewGrass(on root: SCNNode) {
        if root.childNode(withName: "htDtrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.dewDropTrailGrass(index: i)
            g.position = SCNVector3(p.x + -0.5 + Float(i) * 0.1, 0.08, p.z + 0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDtrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.dewDropTrailButterfly(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.2, 0.24, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDewStone(on root: SCNNode) {
        if root.childNode(withName: "htDtrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.dewDropTrailStone(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDewSoil(on root: SCNNode) {
        if root.childNode(withName: "htDtrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.dewDropTrailSoil()
        so.position = SCNVector3(p.x + -0.25, 0.03, p.z + 0.65)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addDewCloth(on root: SCNNode) {
        if root.childNode(withName: "htDtrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.dewDropTrailCloth()
        c.position = SCNVector3(p.x + -0.25, 0.04, p.z + 0.65)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDewBase(on root: SCNNode) {
        if root.childNode(withName: "htDtrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.dewDropTrailBase()
        b.position = SCNVector3(p.x + -0.25, 0.01, p.z + 0.65)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDewShadow(on root: SCNNode) {
        if root.childNode(withName: "htDtrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.dewDropTrailShadow()
        sh.position = SCNVector3(p.x + -0.25, 0.005, p.z + 0.65)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDewDropTrailMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
