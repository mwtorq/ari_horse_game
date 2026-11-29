import SceneKit
import UIKit

/// Soft HT SoftDentalLightBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalLightBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEFBlooms(on: root)
        addGEFStems(on: root)
        addGEFLeaves(on: root)
        addGEFBees(on: root)
        addGEFDew(on: root)
        addGEFGrass(on: root)
        addGEFButterfly(on: root)
        addGEFStone(on: root)
        addGEFSoil(on: root)
        addGEFCloth(on: root)
        addGEFBase(on: root)
        addGEFShadow(on: root)
        polishSoftDentalLightBarnMossCrestMaterials(on: root)
    }

    private static func addGEFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalLightBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEFStems(on root: SCNNode) {
        if root.childNode(withName: "htGEFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalLightBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalLightBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEFBees(on root: SCNNode) {
        if root.childNode(withName: "htGEFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalLightBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEFDew(on root: SCNNode) {
        if root.childNode(withName: "htGEFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalLightBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalLightBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalLightBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEFStone(on root: SCNNode) {
        if root.childNode(withName: "htGEFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalLightBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDentalLightBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDentalLightBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEFBase(on root: SCNNode) {
        if root.childNode(withName: "htGEFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDentalLightBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDentalLightBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalLightBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
