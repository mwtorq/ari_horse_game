import SceneKit
import UIKit

/// Soft HT SoftGloveClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEOBlooms(on: root)
        addIEOStems(on: root)
        addIEOLeaves(on: root)
        addIEOBees(on: root)
        addIEODew(on: root)
        addIEOGrass(on: root)
        addIEOButterfly(on: root)
        addIEOStone(on: root)
        addIEOSoil(on: root)
        addIEOCloth(on: root)
        addIEOBase(on: root)
        addIEOShadow(on: root)
        polishSoftGloveClockBarnMossCrestMaterials(on: root)
    }

    private static func addIEOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEOStems(on root: SCNNode) {
        if root.childNode(withName: "htIEOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEOBees(on root: SCNNode) {
        if root.childNode(withName: "htIEOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEODew(on root: SCNNode) {
        if root.childNode(withName: "htIEODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEOStone(on root: SCNNode) {
        if root.childNode(withName: "htIEOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEOBase(on root: SCNNode) {
        if root.childNode(withName: "htIEOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
