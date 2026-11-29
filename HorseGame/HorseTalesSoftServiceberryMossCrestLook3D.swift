import SceneKit
import UIKit

/// Soft HT SoftServiceberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftServiceberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNlwBlooms(on: root)
        addNlwStems(on: root)
        addNlwLeaves(on: root)
        addNlwBees(on: root)
        addNlwDew(on: root)
        addNlwGrass(on: root)
        addNlwButterfly(on: root)
        addNlwStone(on: root)
        addNlwSoil(on: root)
        addNlwCloth(on: root)
        addNlwBase(on: root)
        addNlwShadow(on: root)
        polishSoftServiceberryMossCrestMaterials(on: root)
    }

    private static func addNlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softServiceberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNlwStems(on root: SCNNode) {
        if root.childNode(withName: "htNlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softServiceberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softServiceberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNlwBees(on root: SCNNode) {
        if root.childNode(withName: "htNlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softServiceberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNlwDew(on root: SCNNode) {
        if root.childNode(withName: "htNlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softServiceberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htNlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softServiceberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softServiceberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNlwStone(on root: SCNNode) {
        if root.childNode(withName: "htNlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softServiceberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htNlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softServiceberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htNlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softServiceberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNlwBase(on root: SCNNode) {
        if root.childNode(withName: "htNlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softServiceberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htNlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNlwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softServiceberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftServiceberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
