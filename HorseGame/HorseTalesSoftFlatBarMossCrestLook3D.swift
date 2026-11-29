import SceneKit
import UIKit

/// Soft HT SoftFlatBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlatBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBABlooms(on: root)
        addDBAStems(on: root)
        addDBALeaves(on: root)
        addDBABees(on: root)
        addDBADew(on: root)
        addDBAGrass(on: root)
        addDBAButterfly(on: root)
        addDBAStone(on: root)
        addDBASoil(on: root)
        addDBACloth(on: root)
        addDBABase(on: root)
        addDBAShadow(on: root)
        polishSoftFlatBarMossCrestMaterials(on: root)
    }

    private static func addDBABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlatBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBAStems(on root: SCNNode) {
        if root.childNode(withName: "htDBAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlatBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlatBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBABees(on root: SCNNode) {
        if root.childNode(withName: "htDBABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlatBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBADew(on root: SCNNode) {
        if root.childNode(withName: "htDBADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlatBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlatBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlatBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBAStone(on root: SCNNode) {
        if root.childNode(withName: "htDBAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlatBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBASoil(on root: SCNNode) {
        if root.childNode(withName: "htDBASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlatBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBACloth(on root: SCNNode) {
        if root.childNode(withName: "htDBACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlatBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBABase(on root: SCNNode) {
        if root.childNode(withName: "htDBABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlatBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlatBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlatBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
