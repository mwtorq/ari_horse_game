import SceneKit
import UIKit

/// Soft HT SoftFixerTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFixerTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMFBlooms(on: root)
        addCMFStems(on: root)
        addCMFLeaves(on: root)
        addCMFBees(on: root)
        addCMFDew(on: root)
        addCMFGrass(on: root)
        addCMFButterfly(on: root)
        addCMFStone(on: root)
        addCMFSoil(on: root)
        addCMFCloth(on: root)
        addCMFBase(on: root)
        addCMFShadow(on: root)
        polishSoftFixerTrayMossCrestMaterials(on: root)
    }

    private static func addCMFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFixerTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMFStems(on root: SCNNode) {
        if root.childNode(withName: "htCMFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFixerTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFixerTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMFBees(on root: SCNNode) {
        if root.childNode(withName: "htCMFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFixerTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMFDew(on root: SCNNode) {
        if root.childNode(withName: "htCMFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFixerTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFixerTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFixerTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMFStone(on root: SCNNode) {
        if root.childNode(withName: "htCMFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFixerTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFixerTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFixerTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMFBase(on root: SCNNode) {
        if root.childNode(withName: "htCMFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFixerTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMFShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFixerTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFixerTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
