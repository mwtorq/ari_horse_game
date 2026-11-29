import SceneKit
import UIKit

/// Soft HT SoftFawnSpotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFawnSpotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXiqBlooms(on: root)
        addXiqStems(on: root)
        addXiqLeaves(on: root)
        addXiqBees(on: root)
        addXiqDew(on: root)
        addXiqGrass(on: root)
        addXiqButterfly(on: root)
        addXiqStone(on: root)
        addXiqSoil(on: root)
        addXiqCloth(on: root)
        addXiqBase(on: root)
        addXiqShadow(on: root)
        polishSoftFawnSpotMossCrestMaterials(on: root)
    }

    private static func addXiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFawnSpotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXiqStems(on root: SCNNode) {
        if root.childNode(withName: "htXiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFawnSpotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFawnSpotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXiqBees(on root: SCNNode) {
        if root.childNode(withName: "htXiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFawnSpotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXiqDew(on root: SCNNode) {
        if root.childNode(withName: "htXiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFawnSpotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htXiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFawnSpotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFawnSpotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXiqStone(on root: SCNNode) {
        if root.childNode(withName: "htXiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFawnSpotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htXiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFawnSpotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htXiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFawnSpotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXiqBase(on root: SCNNode) {
        if root.childNode(withName: "htXiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFawnSpotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htXiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFawnSpotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFawnSpotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
