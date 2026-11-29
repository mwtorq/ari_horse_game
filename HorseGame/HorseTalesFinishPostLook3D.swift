import SceneKit
import UIKit

/// Soft HT finishpost accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFinishPostLook3D {

    static func applyAll(on root: SCNNode) {
        addPoles(on: root)
        addBanner(on: root)
        addStripes(on: root)
        addBases(on: root)
        addFlags(on: root)
        addClock(on: root)
        addRibbons(on: root)
        addCones(on: root)
        addPath(on: root)
        addCamera(on: root)
        addBall(on: root)
        addShadow(on: root)
        polishFinishPostMaterials(on: root)
    

    }
    private static func addPoles(on root: SCNNode) {
        if root.childNode(withName: "htFinishPoles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishPoles"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<2 {
            let p0 = GeometryKit3D.finishPostPole()
            p0.position = SCNVector3(p.x + 5.0 + Float(i) * 2.5, 0, p.z)
            group.addChildNode(p0)
        }
        root.addChildNode(group)
    

    }
    private static func addBanner(on root: SCNNode) {
        if root.childNode(withName: "htFinishBanner", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishBanner"
        let p = WorldCoords3D.place(.raceTrack)
        let b = GeometryKit3D.finishPostBanner()
        b.position = SCNVector3(p.x + 6.25, 3.0, p.z)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addStripes(on root: SCNNode) {
        if root.childNode(withName: "htFinishStripes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishStripes"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<6 {
            let s = GeometryKit3D.finishPostStripe(index: i)
            s.position = SCNVector3(p.x + 5.0, 0.5 + Float(i) * 0.3, p.z + 0.08)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addBases(on root: SCNNode) {
        if root.childNode(withName: "htFinishBases", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishBases"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<2 {
            let b = GeometryKit3D.finishPostBase()
            b.position = SCNVector3(p.x + 5.0 + Float(i) * 2.5, 0, p.z)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addFlags(on root: SCNNode) {
        if root.childNode(withName: "htFinishFlags", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishFlags"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<2 {
            let f = GeometryKit3D.finishPostFlag(index: i)
            f.position = SCNVector3(p.x + 5.0 + Float(i) * 2.5, 3.3, p.z)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addClock(on root: SCNNode) {
        if root.childNode(withName: "htFinishClock", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishClock"
        let p = WorldCoords3D.place(.raceTrack)
        let c = GeometryKit3D.finishPostClock()
        c.position = SCNVector3(p.x + 6.25, 2.5, p.z + 0.1)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addRibbons(on root: SCNNode) {
        if root.childNode(withName: "htFinishRibbons", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishRibbons"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<3 {
            let r = GeometryKit3D.finishPostRibbon(index: i)
            r.position = SCNVector3(p.x + 7.5, 2.5 - Float(i) * 0.1, p.z)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    

    }
    private static func addCones(on root: SCNNode) {
        if root.childNode(withName: "htFinishCones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishCones"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<3 {
            let c = GeometryKit3D.finishPostCone(index: i)
            c.position = SCNVector3(p.x + 4.5 + Float(i) * 1.5, 0, p.z + 1.2)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htFinishPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishPath"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<3 {
            let s = GeometryKit3D.finishPostPath(index: i)
            s.position = SCNVector3(p.x + 6.25, 0, p.z + 1.5 + Float(i) * 0.45)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addCamera(on root: SCNNode) {
        if root.childNode(withName: "htFinishCamera", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishCamera"
        let p = WorldCoords3D.place(.raceTrack)
        let c = GeometryKit3D.finishPostCamera()
        c.position = SCNVector3(p.x + 7.5, 2.8, p.z)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addBall(on root: SCNNode) {
        if root.childNode(withName: "htFinishBall", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishBall"
        let p = WorldCoords3D.place(.raceTrack)
        let b = GeometryKit3D.finishPostBall()
        b.position = SCNVector3(p.x + 5.0, 3.55, p.z)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htFinishShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFinishShadow"
        let p = WorldCoords3D.place(.raceTrack)
        let s = GeometryKit3D.finishPostShadow()
        s.position = SCNVector3(p.x + 6.25, 0.01, p.z)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishFinishPostMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htFinishPoles",
            "htFinishBanner",
            "htFinishStripes",
            "htFinishBases",
            "htFinishFlags",
            "htFinishClock",
            "htFinishRibbons",
            "htFinishCones",
            "htFinishPath",
            "htFinishCamera",
            "htFinishBall",
            "htFinishShadow",
        ]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, names.contains(n) || n.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            if let m = node.geometry?.firstMaterial {
                m.roughness.contents = NSNumber(value: max((m.roughness.contents as? NSNumber)?.doubleValue ?? 0.75, 0.55))
            }
        }
    }
}
