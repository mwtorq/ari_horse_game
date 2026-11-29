import SceneKit
import UIKit

/// Soft HT SoftGagBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGagBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWSBlooms(on: root)
        addAWSStems(on: root)
        addAWSLeaves(on: root)
        addAWSBees(on: root)
        addAWSDew(on: root)
        addAWSGrass(on: root)
        addAWSButterfly(on: root)
        addAWSStone(on: root)
        addAWSSoil(on: root)
        addAWSCloth(on: root)
        addAWSBase(on: root)
        addAWSShadow(on: root)
        polishSoftGagBitMossCrestMaterials(on: root)
    }

    private static func addAWSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGagBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWSStems(on root: SCNNode) {
        if root.childNode(withName: "htAWSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGagBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGagBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWSBees(on root: SCNNode) {
        if root.childNode(withName: "htAWSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGagBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWSDew(on root: SCNNode) {
        if root.childNode(withName: "htAWSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGagBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGagBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGagBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWSStone(on root: SCNNode) {
        if root.childNode(withName: "htAWSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGagBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGagBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGagBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWSBase(on root: SCNNode) {
        if root.childNode(withName: "htAWSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGagBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGagBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGagBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
