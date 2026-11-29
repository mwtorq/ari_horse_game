import SceneKit
import UIKit

/// Soft HT SoftSoakerHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoakerHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNABlooms(on: root)
        addDNAStems(on: root)
        addDNALeaves(on: root)
        addDNABees(on: root)
        addDNADew(on: root)
        addDNAGrass(on: root)
        addDNAButterfly(on: root)
        addDNAStone(on: root)
        addDNASoil(on: root)
        addDNACloth(on: root)
        addDNABase(on: root)
        addDNAShadow(on: root)
        polishSoftSoakerHoseMossCrestMaterials(on: root)
    }

    private static func addDNABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoakerHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNAStems(on root: SCNNode) {
        if root.childNode(withName: "htDNAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoakerHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoakerHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNABees(on root: SCNNode) {
        if root.childNode(withName: "htDNABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoakerHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNADew(on root: SCNNode) {
        if root.childNode(withName: "htDNADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoakerHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoakerHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoakerHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNAStone(on root: SCNNode) {
        if root.childNode(withName: "htDNAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoakerHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNASoil(on root: SCNNode) {
        if root.childNode(withName: "htDNASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoakerHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNACloth(on root: SCNNode) {
        if root.childNode(withName: "htDNACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoakerHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNABase(on root: SCNNode) {
        if root.childNode(withName: "htDNABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoakerHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoakerHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoakerHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
