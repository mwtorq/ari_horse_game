import SceneKit
import UIKit

/// Soft HT SoftFenBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFbcBlooms(on: root)
        addFbcStems(on: root)
        addFbcLeaves(on: root)
        addFbcBees(on: root)
        addFbcDew(on: root)
        addFbcGrass(on: root)
        addFbcButterfly(on: root)
        addFbcStone(on: root)
        addFbcSoil(on: root)
        addFbcCloth(on: root)
        addFbcBase(on: root)
        addFbcShadow(on: root)
        polishSoftFenBlazingCrestMaterials(on: root)
    }

    private static func addFbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbcStems(on root: SCNNode) {
        if root.childNode(withName: "htFbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFbcBees(on root: SCNNode) {
        if root.childNode(withName: "htFbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbcDew(on root: SCNNode) {
        if root.childNode(withName: "htFbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htFbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbcStone(on root: SCNNode) {
        if root.childNode(withName: "htFbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htFbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htFbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbcBase(on root: SCNNode) {
        if root.childNode(withName: "htFbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htFbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
