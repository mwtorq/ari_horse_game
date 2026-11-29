import SceneKit
import UIKit

/// Soft HT SoftBootSoapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootSoapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFIBlooms(on: root)
        addIFIStems(on: root)
        addIFILeaves(on: root)
        addIFIBees(on: root)
        addIFIDew(on: root)
        addIFIGrass(on: root)
        addIFIButterfly(on: root)
        addIFIStone(on: root)
        addIFISoil(on: root)
        addIFICloth(on: root)
        addIFIBase(on: root)
        addIFIShadow(on: root)
        polishSoftBootSoapBarnMossCrestMaterials(on: root)
    }

    private static func addIFIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootSoapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFIStems(on root: SCNNode) {
        if root.childNode(withName: "htIFIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootSoapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootSoapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFIBees(on root: SCNNode) {
        if root.childNode(withName: "htIFIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootSoapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFIDew(on root: SCNNode) {
        if root.childNode(withName: "htIFIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootSoapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootSoapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootSoapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFIStone(on root: SCNNode) {
        if root.childNode(withName: "htIFIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootSoapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFISoil(on root: SCNNode) {
        if root.childNode(withName: "htIFISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootSoapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFICloth(on root: SCNNode) {
        if root.childNode(withName: "htIFICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootSoapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFIBase(on root: SCNNode) {
        if root.childNode(withName: "htIFIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootSoapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootSoapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootSoapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
