import SceneKit
import UIKit

/// Soft HT SoftTriticale accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTriticaleLook3D {

    static func applyAll(on root: SCNNode) {
        addTrcBlooms(on: root)
        addTrcStems(on: root)
        addTrcLeaves(on: root)
        addTrcBees(on: root)
        addTrcDew(on: root)
        addTrcGrass(on: root)
        addTrcButterfly(on: root)
        addTrcStone(on: root)
        addTrcSoil(on: root)
        addTrcCloth(on: root)
        addTrcBase(on: root)
        addTrcShadow(on: root)
        polishSoftTriticaleMaterials(on: root)
    }

    private static func addTrcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTriticaleBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrcStems(on root: SCNNode) {
        if root.childNode(withName: "htTrcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTriticaleStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTriticaleLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrcBees(on root: SCNNode) {
        if root.childNode(withName: "htTrcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTriticaleBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrcDew(on root: SCNNode) {
        if root.childNode(withName: "htTrcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTriticaleDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrcGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTriticaleGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTriticaleButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrcStone(on root: SCNNode) {
        if root.childNode(withName: "htTrcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTriticaleStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrcSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTriticaleSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrcCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTriticaleCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrcBase(on root: SCNNode) {
        if root.childNode(withName: "htTrcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTriticaleBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrcShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTriticaleShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTriticaleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
