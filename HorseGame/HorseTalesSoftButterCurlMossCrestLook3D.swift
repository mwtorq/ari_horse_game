import SceneKit
import UIKit

/// Soft HT SoftButterCurlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterCurlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXPBlooms(on: root)
        addDXPStems(on: root)
        addDXPLeaves(on: root)
        addDXPBees(on: root)
        addDXPDew(on: root)
        addDXPGrass(on: root)
        addDXPButterfly(on: root)
        addDXPStone(on: root)
        addDXPSoil(on: root)
        addDXPCloth(on: root)
        addDXPBase(on: root)
        addDXPShadow(on: root)
        polishSoftButterCurlMossCrestMaterials(on: root)
    }

    private static func addDXPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterCurlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXPStems(on root: SCNNode) {
        if root.childNode(withName: "htDXPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterCurlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterCurlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXPBees(on root: SCNNode) {
        if root.childNode(withName: "htDXPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterCurlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXPDew(on root: SCNNode) {
        if root.childNode(withName: "htDXPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterCurlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterCurlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterCurlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXPStone(on root: SCNNode) {
        if root.childNode(withName: "htDXPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterCurlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softButterCurlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softButterCurlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXPBase(on root: SCNNode) {
        if root.childNode(withName: "htDXPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softButterCurlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softButterCurlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterCurlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
